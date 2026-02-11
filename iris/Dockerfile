FROM containers.intersystems.com/intersystems/iris:latest-cd

# now for InterSystems IRIS

USER root

ENV SRC_DIR=/home/irisowner
ENV ISC_CPF_MERGE_FILE=/usr/irissys/mgr/merge.cpf
ENV TZ=CST-8

RUN mkdir /home/irisowner/src
RUN mkdir /home/irisowner/csp

COPY --chown=$ISC_PACKAGE_MGRUSER:$ISC_PACKAGE_IRISGROUP iris.key /usr/irissys/mgr/iris.key
COPY --chown=$ISC_PACKAGE_MGRUSER:$ISC_PACKAGE_IRISGROUP src /home/irisowner/src
COPY --chown=$ISC_PACKAGE_MGRUSER:$ISC_PACKAGE_IRISGROUP iris.script iris.script
COPY --chown=$ISC_PACKAGE_MGRUSER:$ISC_PACKAGE_IRISGROUP merge.cpf $ISC_PACKAGE_INSTALLDIR/mgr/merge.cpf

USER ${ISC_PACKAGE_MGRUSER}


RUN iris start IRIS \
  && touch /home/irisowner/uctlog.txt \
  && iris session IRIS < iris.script \
  && iris stop IRIS quietly \
  && rm -f $ISC_PACKAGE_INSTALLDIR/mgr/journal.log \
  && rm -f $ISC_PACKAGE_INSTALLDIR/mgr/IRIS.WIJ \
  && rm -f $ISC_PACKAGE_INSTALLDIR/mgr/iris.ids \
  && rm -f $ISC_PACKAGE_INSTALLDIR/mgr/alerts.log \
  && rm -f $ISC_PACKAGE_INSTALLDIR/mgr/journal/* \
  && rm -f $ISC_PACKAGE_INSTALLDIR/mgr/messages.log \
  && rm -rf $SRC_DIR/isc $SRC_DIR/rtn \
  && touch $ISC_PACKAGE_INSTALLDIR/mgr/messages.log

HEALTHCHECK --interval=5s CMD /irisHealth.sh || exit 1
