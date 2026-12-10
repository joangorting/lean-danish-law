import DkLaw.Basic

namespace DkLaw.D.B20220108005
open DkLaw

def law : Law :=
  ⟨"B20220108005", "/eli/lta/2022/1080", "BEKH",
   "Bekendtgørelse om tildeling af koncessionskontrakter", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "134 a", 0⟩, ⟨"§ 4, stk. 1", "135", 0⟩, ⟨"§ 4, stk. 1", "137", 0⟩, ⟨"§ 4, stk. 1", "138", 0⟩, ⟨"§ 4, stk. 1", "177", 5⟩, ⟨"§ 4, stk. 3", "4", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 1", "§ 134 a", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 135", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 137", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 138", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 177", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220108005
