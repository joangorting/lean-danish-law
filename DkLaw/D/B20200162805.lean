import DkLaw.Basic

namespace DkLaw.D.B20200162805
open DkLaw

def law : Law :=
  ⟨"B20200162805", "/eli/lta/2020/1628", "BEKH",
   "Bekendtgørelse om tilskud til integreret havpolitik", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 8, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 4", "13", 0⟩, ⟨"§ 4", "14", 0⟩, ⟨"§ 4", "15", 0⟩, ⟨"§ 5, stk. 6", "5", 2⟩, ⟨"§ 7", "5", 2⟩, ⟨"§ 7", "5", 3⟩, ⟨"§ 7", "10", 0⟩, ⟨"§ 7", "11", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "14", 0⟩, ⟨"§ 9, stk. 1", "15", 0⟩, ⟨"§ 10, stk. 2", "5", 3⟩, ⟨"§ 10, stk. 3", "5", 4⟩, ⟨"§ 11", "13", 5⟩, ⟨"§ 11", "13", 6⟩, ⟨"§ 13, stk. 4", "8", 0⟩, ⟨"§ 13, stk. 6", "5", 3⟩, ⟨"§ 13, stk. 6", "5", 5⟩, ⟨"§ 13, stk. 8", "15", 1⟩, ⟨"§ 15, stk. 5", "15", 3⟩, ⟨"§ 18, stk. 1", "9", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "8", 0⟩, ⟨"§ 19", "14", 0⟩, ⟨"§ 20, stk. 1", "15", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200162805
