FROM alpine:3.20 AS builder

RUN apk add --no-cache \
    ocaml \
    ocaml-findlib \
    make \
    m4 \
    gmp-dev \
    bash \
    gcc \
    musl-dev \
    libc-dev

WORKDIR /app

COPY . .

RUN make clean && make

FROM alpine:3.20

WORKDIR /app

#COPY --from=builder /app/marina .
#
#ENTRYPOINT ["./marina"]
RUN apk add --no-cache python3 py3-pip

RUN python3 -m venv /venv
ENV PATH="/venv/bin:$PATH"

RUN pip install --no-cache-dir flask

COPY --from=builder /app/marina .

COPY server.py .

COPY templates/ templates/

EXPOSE 8080

CMD ["python", "server.py"]