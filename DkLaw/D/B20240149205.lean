import DkLaw.Basic

namespace DkLaw.D.B20240149205
open DkLaw

def law : Law :=
  ⟨"B20240149205", "/eli/lta/2024/1492", "BEKH",
   "Bekendtgørelse om udgangstilladelse m.v. til personer, der er anbragt i hospital eller institution i henhold til strafferetlig afgørelse eller i medfør af farlighedsdekret", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 6, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 2", "2", 0⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 17, stk. 2", "1", 0⟩, ⟨"§ 17, stk. 2", "2", 0⟩, ⟨"§ 17, stk. 2", "3", 0⟩, ⟨"§ 17, stk. 2", "6", 1⟩, ⟨"§ 17, stk. 5", "8", 0⟩, ⟨"§ 17, stk. 6", "6", 1⟩, ⟨"§ 18", "2", 0⟩, ⟨"§ 18", "3", 0⟩, ⟨"§ 19, stk. 1", "5", 0⟩, ⟨"§ 19, stk. 2", "5", 0⟩, ⟨"§ 20", "10", 0⟩, ⟨"§ 21", "7", 0⟩, ⟨"§ 22, stk. 1", "1", 0⟩, ⟨"§ 22, stk. 1", "2", 0⟩, ⟨"§ 22, stk. 1", "3", 0⟩, ⟨"§ 22, stk. 1", "6", 0⟩, ⟨"§ 22, stk. 1", "8", 0⟩, ⟨"§ 22, stk. 1", "12", 3⟩, ⟨"§ 22, stk. 1", "13", 3⟩, ⟨"§ 22, stk. 1", "14", 0⟩, ⟨"§ 22, stk. 2", "5", 0⟩, ⟨"§ 22, stk. 3", "10", 0⟩, ⟨"§ 22, stk. 3", "11", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240149205
