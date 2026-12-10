import DkLaw.Basic

namespace DkLaw.D.B20230147605
open DkLaw

def law : Law :=
  ⟨"B20230147605", "/eli/lta/2023/1476", "BEKH",
   "Bekendtgørelse for Grønland om lodsning m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 6, []⟩ .leaf)) "13" ⟨"active", 5, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 4", "9", 0⟩, ⟨"§ 8, stk. 1", "3", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 9, stk. 1", "6", 1⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 14, stk. 1", "8", 4⟩, ⟨"§ 14, stk. 1", "12", 2⟩, ⟨"§ 14, stk. 1", "12", 5⟩, ⟨"§ 15, stk. 2", "8", 4⟩, ⟨"§ 15, stk. 2", "12", 2⟩, ⟨"§ 15, stk. 2", "12", 5⟩, ⟨"§ 15, stk. 2", "15", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230147605
