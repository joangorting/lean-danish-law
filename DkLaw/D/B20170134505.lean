import DkLaw.Basic

namespace DkLaw.D.B20170134505
open DkLaw

def law : Law :=
  ⟨"B20170134505", "/eli/lta/2017/1345", "BEKH",
   "Bekendtgørelse om forhandling af visse jern- og vitaminpræparater samt visse antiparasitære lægemidler til dyr uden for apotek", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 1⟩, ⟨"§ 3", "1", 1⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 6, stk. 1", "1", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 14, stk. 1", "20", 0⟩, ⟨"§ 22, stk. 1", "6", 2⟩, ⟨"§ 22, stk. 1", "6", 3⟩, ⟨"§ 22, stk. 1", "7", 0⟩, ⟨"§ 22, stk. 1", "13", 0⟩, ⟨"§ 22, stk. 1", "14", 2⟩, ⟨"§ 22, stk. 1", "14", 3⟩, ⟨"§ 22, stk. 1", "14", 4⟩, ⟨"§ 22, stk. 1", "15", 0⟩, ⟨"§ 22, stk. 1", "17", 0⟩, ⟨"§ 22, stk. 1", "18", 0⟩, ⟨"§ 22, stk. 1", "19", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 22, stk. 1", "§ 19", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170134505
