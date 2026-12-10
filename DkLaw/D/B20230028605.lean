import DkLaw.Basic

namespace DkLaw.D.B20230028605
open DkLaw

def law : Law :=
  ⟨"B20230028605", "/eli/lta/2023/286", "BEKH",
   "Bekendtgørelse om kategorisering, klassifikation, transport samt udtømning af flydende stoffer, der transporteres i bulk", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 4, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "4", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6", "10", 0⟩, ⟨"§ 6", "13", 0⟩, ⟨"§ 6", "7", 0⟩, ⟨"§ 6", "8", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "13", 0⟩, ⟨"§ 10, stk. 3", "12", 0⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 11, stk. 1", "13", 0⟩, ⟨"§ 11, stk. 3", "13", 0⟩, ⟨"§ 11, stk. 3", "12", 0⟩, ⟨"§ 11, stk. 4", "13", 0⟩, ⟨"§ 11, stk. 4", "12", 0⟩, ⟨"§ 12, stk. 1", "13", 0⟩, ⟨"§ 12, stk. 2", "13", 0⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 18, stk. 1", "5", 0⟩, ⟨"§ 18, stk. 1", "6", 0⟩, ⟨"§ 18, stk. 1", "8", 0⟩, ⟨"§ 18, stk. 1", "10", 3⟩, ⟨"§ 18, stk. 1", "11", 1⟩, ⟨"§ 18, stk. 1", "12", 1⟩, ⟨"§ 18, stk. 1", "12", 2⟩, ⟨"§ 18, stk. 1", "13", 0⟩, ⟨"§ 18, stk. 1", "16", 1⟩, ⟨"§ 18, stk. 1", "4", 2⟩, ⟨"§ 18, stk. 1", "9", 0⟩, ⟨"§ 18, stk. 1", "10", 1⟩, ⟨"§ 18, stk. 1", "10", 2⟩, ⟨"§ 18, stk. 1", "11", 2⟩, ⟨"§ 18, stk. 1", "11", 3⟩, ⟨"§ 18, stk. 1", "11", 4⟩, ⟨"§ 18, stk. 1", "16", 2⟩, ⟨"§ 18, stk. 1", "16", 3⟩, ⟨"§ 18, stk. 1", "14", 2⟩, ⟨"§ 18, stk. 1", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230028605
