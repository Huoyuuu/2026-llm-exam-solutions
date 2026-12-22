#import "../template.typ": *
#set document(title:"大模型技术深度解析　开卷参考讲义")
#show: conf.with(course:[大模型技术深度解析])
#set par(leading:0.64em,spacing:0.72em)
#let num(h)=counter(heading).at(h.location()).map(str).join(".")
#set page(header:context {
  let p=here().page()
  if p==1 {return}
  let hs=query(heading.where(level:2))
  let cur=hs.filter(h=>h.location().page()==p)
  let prev=hs.filter(h=>h.location().page() < p)
  if prev.len() > 0 and (cur.len()==0 or cur.first().location().position().y > 71pt) {cur=(prev.last(),)+cur}
  grid(columns:(1fr,auto),align:horizon,text(font:sans,size:9pt)[大模型技术深度解析　开卷参考讲义],text(font:sans,weight:"bold",size:13pt)[#if cur.len() > 0 {num(cur.first()); if cur.len() > 1 [–#num(cur.last())]} else [考场速查]])
  v(-0.45em)
  line(length:100%,stroke:0.6pt)
},footer:context {
  h(1fr)
  text(font:sans,weight:"bold",size:11pt,counter(page).display())
})
#let cues=(
[词序互换、位置编码、正弦与余弦、RoPE],
[查询与键、缩放点积、多头、FFN、层归一化],
[右移、因果掩码、交叉注意力、训练与推理、KV 缓存],
[BERT、T5、GPT、三类架构的任务选择],
[7B 参数估算、稀疏激活、专家过载、Switch],
[长序列、状态空间、选择性扫描、Mamba],
[ChatGPT、指令与偏好、模型能力评测],
[#text("预训练、对齐、继续预训练、SFT、交叉熵、损失掩码、RAG")],
[#text("奖励模型、PPO、KL、DPO、ORPO、KTO、GRPO、RLVR")],
[#text("Adapter、Prompt、Prefix、P-Tuning、LoRA、秩与缩放、AdaLoRA、DoRA、IA³")],
[#text("QLoRA、NF4、双重量化、分页优化器、梯度检查点、24GB、部署")],
[#text("事实性、忠实性、实体关系、知识冲突、参数记忆、解码误差")],
[#text("事实核验、NLI、SelfCheck、语义熵、置信校准、拒答")],
[#text("RAG、解析、Chunk、Overlap、Embedding、余弦、向量索引、HNSW、IVF")],
[#text("BM25、混合检索、RRF、HyDE、Cross-Encoder、Recall、MRR")],
[#text("Self-RAG、CRAG、GraphRAG、RAPTOR、Agentic RAG、研究生问答")],
[#text("因果追踪、ROME、MEMIT、MEND、SERAC、局部性、专业问答消融")],
[#text("任务增量、领域增量、类增量、AA、AIA、BWT、FGT、FWT")],
[#text("经验回放、DGR、主动学习、GEM、A-GEM、EWC、SI、LwF、PackNet")],
[#text("CPT、DAPT、TAPT、验证损失、PPL、校园助手、2000 条问答与 300 条回放")],
[#text("CFT、指令任务、LAMOL、SeqLoRA、IncLoRA、O-LoRA、客服成绩")],
[#text("工具反馈、Self-Refine、Self-Instruct、STaR、RSI、筛选偏差")],
[#text("AI4People、群体与个体公平、反事实、推荐率、机会均等、均等化赔率")],
[#text("CDA、Group DRO、SFT、CAI、Safe RLHF、奖励投机、迎合、误拒")],
[#text("隐私威胁、差分隐私、DP-SGD、联邦学习、访问控制、机器遗忘")],
[#text("提示注入、越狱、投毒、StruQ、CaMeL、授权交集、共同错误与恢复")],
[#text("BERT、ViT、Patch Embedding、CLS、CNN、掩码图像建模")],
[#text("双塔、对比学习、图文矩阵、温度、零样本迁移、负样本、提示集成")],
[#text("MED、ITC、ITM、LM、CapFilt、BLIP-2、Q-Former、LLaMA-Adapter")],
[#text("GPT-1/2/3、InstructGPT、LLaMA、MLA、稀疏注意力、R1-Zero、蒸馏")],
[#text("Gemini、原生多模态、VideoChat、Qwen-VL、动态 token、M-RoPE、时间戳")],
[#text("Chatbot、感知与行动、状态、自动评测、SWE-bench、多模态与多智能体")],
[#text("滑动窗口、重要性堆、摘要、长期记忆、文件检索、RAG、LLM Wiki")],
[#text("函数调用、调度、固定工作流、ReAct、Plan-and-Execute、反馈与恢复")],
[#text("CoT、Least-to-Most、Reflexion、自我一致性、ToT、MCTS、LATS")],
[#text("困惑度、条件熵、突发性、监督分类、DetectGPT、Fast-DetectGPT")],
[#text("GAN、扩散、空间伪影、频率谱、模型指纹、局部定位、光流、音画融合")],
[#text("被动检测、绿色词表、z 统计量、数字水印、SynthID、C2PA、来源链")],
[#text("ROC、AUC、Precision、Recall、FPR、阈值、跨域泛化、有效规避率")],
)
#let tasks=(
([第1讲　课堂习题 1　三种架构与任务选择],<q1>),
([第1讲　课堂习题 2　位置编码],<q2>),
([第1讲　课堂习题 3　模型能力评测],<q3>),
([第2讲　补充例题　显存瓶颈的判断],<e24>),
([第2讲　课堂习题 1　预训练之后还要学什么],<t21>),
([第2讲　课堂习题 2　全参数微调和 LoRA],<t22>),
([第2讲　课堂习题 3　大模型对齐],<t23>),
([第3讲　课堂习题 1　研究生学术问答系统],<t31>),
([第3讲　课堂习题 2　企业客服的四种错误],<t32>),
([第3讲　课堂习题 3　专业问答的设计与验证],<t33>),
([第4讲　课堂习题 1　持续学习单项选择],<t41>),
([第4讲　课堂习题 2　三种环境的数字识别],<t42>),
([第4讲　课堂习题 3　校园服务助手的每月更新],<t43>),
([第4讲　课堂习题 4　客服三项任务的取舍],<t44>),
([第5讲　综合练习 1　奖学金材料初筛],<t51>),
([第6讲　补充例题　零样本识别的反例],<e62>),
([第6讲　补充例题　从视频找出短促动作],<e65>),
([第7讲　课堂作业 1　文件检索、RAG 与 LLM Wiki],<t71>),
([第7讲　课堂作业 2　三种执行流程],<t72>),
([第8讲　补充例题　视频来源与事件真实性],<e82>),
([第8讲　补充例题　从检测率反推报警可信度],<e84>),
)
#let title(s)=block(above:6pt,below:8pt,text(font:sans,size:13pt,weight:"bold",s))
#align(center)[
  #text(size:19pt,weight:"bold")[大模型技术深度解析　开卷参考讲义]
  #v(5pt)
  #text(size:10.5pt)[GitHub：#link("https://github.com/Huoyuuu/2026-llm-exam-solutions")[https://github.com/Huoyuuu/2026-llm-exam-solutions]]
]
#v(5pt)
#for (j,rg) in ((0,22),(22,39)).enumerate(){
  title(("按题干关键词查找　·　模型原理、训练、知识与持续学习","按题干关键词查找　·　治理、多模态、智能体与生成内容").at(j))
  context {
    let hs=query(heading.where(level:2))
    set table(inset:(x:4pt,y:4.65pt))
    three-line(columns:(1.5fr,1fr,auto,auto),align:(left,left,center,center),
      ([题目里出现的词],[知识点],[节号],[页]),
      ..range(..rg).map(i=>{let h=hs.at(i); (cues.at(i),h.body,num(h),str(counter(page).at(h.location()).first()))}).flatten())
  }
  title("课堂作业与例题")
  context {
    set table(inset:(x:4pt,y:3.35pt))
    let ts=if j==0 {tasks.slice(0,14)} else {tasks.slice(14)}
    three-line(columns:(1fr,auto),align:(left,center),([题目],[页]),
      ..ts.map(t=>(t.first(),pg(t.last()))).flatten())
  }
  if j==1 {
    title("按现象区分相近问题")
    context {
      let hs=query(heading.where(level:2))
      let loc(id)={
        let h=hs.find(h=>num(h)==id)
        [#id　#counter(page).at(h.location()).first() 页]
      }
      let routes=(
        ("记住旧规定，还是忘了旧能力？","错用过期版本","3.1","月度更新与回放","4.3"),
        ("文档很多，先训练还是先检索？","学术语与行为","2.1","建索引与切分","3.3"),
        ("已经给了正确材料，仍答不对","核验引用与断言","3.2","编辑反复误记的事实","3.6"),
        ("搜索指标提高，实际回答却变差","重排和必要证据","3.4","完整问答对照实验","3.6"),
        ("权重没改，旧任务怎么会退步？","低秩增量怎样工作","2.3","适配器干扰与回放","4.4"),
        ("显存不够，究竟要压缩什么？","训练峰值与量化","2.4","生成缓存与注意力","6.4"),
        ("几次回答一样就一定对吗？","语义熵与事实核验","3.2","路径投票与树搜索","7.4"),
        ("收到邮件后自动发出附件","输入权限与委托","5.4","工具执行与回执","7.3"),
        ("图中对象都认得，关系却说反了","全局匹配的局限","6.2","区域交互与生成","6.3"),
        ("视频里没看到，还是检测有误？","采样和时间位置","6.5","光流和音画一致性","8.2"),
        ("两种比例的分母有什么区别？","合格者与被推荐者","5.1","检出率与报警可信度","8.4"),
        ("有来源记录，能否认定内容真实？","水印与来源声明","8.3","事实和材料忠实性","3.1"),
      )
      set table(inset:(x:3pt,y:3.2pt))
      three-line(columns:(1.45fr,1fr,auto,1fr,auto),align:(left,left,right,left,right),
        ([题干线索],[切入点一],[节号与页],[切入点二],[节号与页]),
        ..routes.map(r=>(r.at(0),r.at(1),loc(r.at(2)),r.at(3),loc(r.at(4)))).flatten())
    }
  }
  pagebreak()
}

#include "chapter.typ"
#include "rest.typ"
#include "2.typ"
#include "3.typ"
#include "4.typ"
#include "5.typ"
#include "6.typ"
#include "7.typ"
#include "8.typ"
