# Apollo V4 defaults for the GCC Makefile (this fork's apollo branch only):
# the 68080 build, the MCC and SDI headers of apollo/include (the toolchain
# has no NList, TextEditor or SDI headers) and FlexCat from ApolloCrossDev.
# Override any of them on the make command line.
CPU ?= 080
MUI_INC ?= apollo/include
FLEXCAT ?= $(firstword $(wildcard $(HOME)/ApolloCrossDev/Tools/ApolloOS/bin/flexcat) flexcat)
