import DkLaw.Basic

namespace DkLaw.D.A20070141029
open DkLaw

def law : Law :=
  ⟨"A20070141029", "/eli/lta/2007/1410", "LBKH",
   "Bekendtgørelse af lov om indhentning af tilbud på visse offentlige og offentligt støttede kontrakter", "Tilbudsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 7, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "15 a" ⟨"active", 3, []⟩ .leaf) "15 b" ⟨"active", 1, []⟩ (.node (.node .leaf "15 c" ⟨"active", 5, []⟩ .leaf) "15 d" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "3", 2⟩, ⟨"§ 1, stk. 3", "7", 0⟩, ⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 3, stk. 3", "11", 0⟩, ⟨"§ 6, stk. 3", "1", 2⟩, ⟨"§ 11, stk. 3", "7", 0⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 12, stk. 3", "1", 2⟩, ⟨"§ 12, stk. 4", "1", 2⟩, ⟨"§ 14, stk. 3", "8", 3⟩, ⟨"§ 14, stk. 3", "12", 6⟩, ⟨"§ 14, stk. 3", "15", 2⟩, ⟨"§ 15, stk. 2", "11", 0⟩, ⟨"§ 15, stk. 3", "11", 0⟩, ⟨"§ 15, stk. 4", "11", 0⟩, ⟨"§ 15 a, stk. 1", "15 b", 0⟩, ⟨"§ 15 c, stk. 1", "15 a", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20070141029
