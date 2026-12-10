import DkLaw.Basic

namespace DkLaw.D.B20230117305
open DkLaw

def law : Law :=
  ⟨"B20230117305", "/eli/lta/2023/1173", "BEKH",
   "Bekendtgørelse om forbud mod markedsføring af visse engangsplastprodukter m.v. og om krav til visse andre engangsplastprodukter", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 3", "6", 0⟩, ⟨"§ 7, stk. 4", "6", 0⟩, ⟨"§ 13, stk. 1", "3", 0⟩, ⟨"§ 13, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 2", "8", 0⟩, ⟨"§ 13, stk. 2", "9", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 14", "3", 0⟩, ⟨"§ 14", "9", 0⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 16, stk. 1", "3", 0⟩, ⟨"§ 16, stk. 1", "9", 0⟩, ⟨"§ 16, stk. 2", "3", 0⟩, ⟨"§ 16, stk. 2", "9", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 18, stk. 1", "3", 0⟩, ⟨"§ 18, stk. 1", "7", 0⟩, ⟨"§ 18, stk. 1", "8", 0⟩, ⟨"§ 18, stk. 1", "9", 0⟩, ⟨"§ 18, stk. 1", "10", 0⟩, ⟨"§ 18, stk. 1", "11", 0⟩, ⟨"§ 18, stk. 1", "13", 0⟩, ⟨"§ 18, stk. 1", "14", 0⟩, ⟨"§ 18, stk. 1", "16", 1⟩, ⟨"§ 18, stk. 1", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230117305
