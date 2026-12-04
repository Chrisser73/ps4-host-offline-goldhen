FROM --platform=$BUILDPLATFORM alpine/git AS host-source

WORKDIR /work

# psx8.github.io now vendors its own 14.00-14.02 (Afterglow + GoldHEN) host
# under www/1400, selector route included, so it is no longer cloned or
# patched in separately here.
RUN git clone --depth 1 https://github.com/psx8/psx8.github.io.git www

COPY scripts/ /overlays/scripts/

RUN cd /overlays \
    && sh scripts/apply-pspulse-color-overrides.sh /work/www \
    && rm -rf /work/www/.git

FROM nginx:alpine

COPY default.conf /etc/nginx/conf.d/default.conf
COPY --from=host-source /work/www/ /usr/share/nginx/html/
