import DkLaw.Basic

namespace DkLaw.D.B20220151105
open DkLaw

def law : Law :=
  ⟨"B20220151105", "/eli/lta/2022/1511", "BEKH",
   "Bekendtgørelse om lærepladsafhængigt AUB-bidrag", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "21 a", 5⟩, ⟨"§ 6, stk. 3", "11", 0⟩, ⟨"§ 10", "14", 0⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 12", "1", 0⟩, ⟨"§ 13, stk. 2", "15", 0⟩, ⟨"§ 13, stk. 2", "14", 0⟩, ⟨"§ 14, stk. 1", "15", 0⟩, ⟨"§ 14, stk. 3", "15", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 15", "7", 0⟩, ⟨"§ 15", "8", 0⟩, ⟨"§ 17, stk. 5", "14", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 1", "§ 21 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220151105
