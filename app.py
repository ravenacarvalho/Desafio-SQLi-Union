import pymysql
from os import getenv
from waitress import serve
from flask import Flask, request, render_template, abort

app = Flask(__name__)

def get_conn():
    conn = {
        "host": getenv("MYSQL_HOST", "mysql"),
        "user": getenv("MYSQL_USER", "root"),
        "password": getenv("MYSQL_PASSWORD", "rootpassword"),
        "database": getenv("MYSQL_DATABASE", "testdb"),
        "autocommit": True,
        "read_timeout": 60,
        "client_flag": 65536,
    }
    return pymysql.connect(**conn)

@app.route("/")
def index():
    return render_template("index.html", title="Busca Vulnerável SQLi Union")

@app.route("/search")
def search():
    q = request.args.get("q", "")
    query = "SELECT id, name, description FROM courses WHERE name LIKE '%%{}%%'".format(q)

    try:
        con = get_conn()
        cur = con.cursor()
        cur.execute(query)
        rows = cur.fetchall()
    except Exception as e:
        return render_template("results.html", title="Search Results (error)", rows=[], error=str(e), raw_query=query)
    finally:
        try:
            cur.close()
            con.close()
        except:
            pass

    return render_template("results.html", title="Search Results", rows=rows, raw_query=query)


if __name__ == "__main__":
    serve(app, host="0.0.0.0", port=80)
