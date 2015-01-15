# rundontwalk
# script to run the examples wrapped in dontrun{} chunks

package <- 'mirt'

require(mirt)
require(devtools)
library(tools)
wd <- '~/Desktop/Git'
setwd(paste(wd, package, 'man', sep='/'))
docs <- dir()
docs <- docs[!(grepl('-class.Rd', docs) | grepl('-package.Rd', docs))]

#specific omits
if(package == 'mirt')
    docs <- docs[!(docs %in% c('mirt.model.Rd'))]

setwd('~/Desktop')
try(system('mkdir package_examples'), TRUE)
setwd('package_examples')

for(i in 1L:length(docs)){
    path <- paste0(wd, '/', package, '/man/', docs[i], collapse='')
    docname <- paste0(strsplit(docs[i], split = '\\.Rd')[[1]], '.R')
    Rd2ex(path, docname, commentDontrun = FALSE)
    read <- readLines(docname)
    read <- read[-c(length(read):(length(read)-3))]
    fileConn <- file(paste0(docname, 'md'))
    out <- c(read[1:2], '\n```{r }', read[-c(1:8)], '```\n')
    writeLines(out, fileConn)
    close(fileConn)
    knitr::knit2html(paste0(docname, 'md'))
}

system('rm *.R *.md')
system('rm *.Rmd')

