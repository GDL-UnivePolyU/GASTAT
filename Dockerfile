FROM pytorch/pytorch:2.7.1-cuda12.6-cudnn9-devel
RUN pip install --no-cache-dir torch_geometric==2.6.1 torchvision==0.22.1
RUN pip install --no-cache-dir \
    pyg_lib==0.4.0+pt27cu126 \
    torch_scatter==2.1.2+pt27cu126 \
    torch_sparse==0.6.18+pt27cu126 \
    torch_cluster==1.6.3+pt27cu126 \
    torch_spline_conv==1.2.2+pt27cu126 \
    -f https://data.pyg.org/whl/torch-2.7.0+cu126.html
RUN pip install --no-cache-dir cupy-cuda12x==13.6.0 && \
    pip install nx-cugraph-cu12==25.8.0 --extra-index-url https://pypi.nvidia.com

RUN apt-get update && apt-get install -y git rsync curl wget unzip unrar bzip2 tar p7zip-full && apt-get clean
RUN pip install --no-cache-dir autopep8
ADD requirements.txt /tmp/requirements.txt
RUN pip install -r /tmp/requirements.txt

ENV PIP_USER=0
ENV PATH=/root/.local/bin:$PATH

CMD [ "/bin/bash" ]
