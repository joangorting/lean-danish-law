import DkLaw.Basic

namespace DkLaw.D.B20230157805
open DkLaw

def law : Law :=
  ⟨"B20230157805", "/eli/lta/2023/1578", "BEKH",
   "Bekendtgørelse for Færøerne om opgørelse af risikoeksponeringer, kapitalgrundlag og solvensbehov", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 8, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 8, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 10, stk. 2", "167", 1⟩, ⟨"§ 10, stk. 2", "167", 2⟩, ⟨"§ 10, stk. 2", "168", 0⟩, ⟨"§ 10, stk. 2", "167", 3⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "158", 0⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 10, stk. 5", "169", 2⟩, ⟨"§ 10, stk. 5", "169", 3⟩, ⟨"§ 10, stk. 5", "169", 4⟩, ⟨"§ 10, stk. 5", "169", 5⟩, ⟨"§ 10, stk. 5", "170", 0⟩, ⟨"§ 10, stk. 5", "171", 0⟩, ⟨"§ 10, stk. 5", "10", 1⟩, ⟨"§ 10, stk. 6", "172", 0⟩, ⟨"§ 10, stk. 6", "177", 0⟩, ⟨"§ 10, stk. 6", "10", 1⟩, ⟨"§ 10, stk. 7", "10", 1⟩, ⟨"§ 13, stk. 1", "3", 1⟩, ⟨"§ 13, stk. 1", "4", 1⟩, ⟨"§ 13, stk. 1", "6", 1⟩, ⟨"§ 13, stk. 1", "6", 2⟩, ⟨"§ 13, stk. 1", "8", 0⟩, ⟨"§ 13, stk. 1", "9", 0⟩, ⟨"§ 13, stk. 1", "13", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 10, stk. 2", "§ 167", "missing_para"⟩, ⟨"§ 10, stk. 2", "§ 167", "missing_para"⟩, ⟨"§ 10, stk. 2", "§ 168", "missing_para"⟩, ⟨"§ 10, stk. 2", "§ 167", "missing_para"⟩, ⟨"§ 10, stk. 4", "§ 158", "missing_para"⟩, ⟨"§ 10, stk. 5", "§ 169", "missing_para"⟩, ⟨"§ 10, stk. 5", "§ 169", "missing_para"⟩, ⟨"§ 10, stk. 5", "§ 169", "missing_para"⟩, ⟨"§ 10, stk. 5", "§ 169", "missing_para"⟩, ⟨"§ 10, stk. 5", "§ 170", "missing_para"⟩, ⟨"§ 10, stk. 5", "§ 171", "missing_para"⟩, ⟨"§ 10, stk. 6", "§ 172", "missing_para"⟩, ⟨"§ 10, stk. 6", "§ 177", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230157805
