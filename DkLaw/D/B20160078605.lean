import DkLaw.Basic

namespace DkLaw.D.B20160078605
open DkLaw

def law : Law :=
  ⟨"B20160078605", "/eli/lta/2016/786", "BEKH",
   "Bekendtgørelse for Grønland om forældremyndighed m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 6", "2", 1⟩, ⟨"§ 7", "1", 4⟩, ⟨"§ 9, stk. 1", "11", 1⟩, ⟨"§ 9, stk. 1", "11", 2⟩, ⟨"§ 9, stk. 1", "11", 3⟩, ⟨"§ 9, stk. 1", "11", 4⟩, ⟨"§ 10, stk. 1", "11", 1⟩, ⟨"§ 10, stk. 1", "11", 2⟩, ⟨"§ 10, stk. 1", "11", 6⟩, ⟨"§ 16", "1", 0⟩, ⟨"§ 17", "15", 1⟩, ⟨"§ 17", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160078605
