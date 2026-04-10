FROM alpine:3.23.3
ARG SOURCE_DATE_EPOCH
RUN echo "This is a test" >test && touch --date="@${SOURCE_DATE_EPOCH}" test
