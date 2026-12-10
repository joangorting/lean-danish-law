import DkLaw.Basic

namespace DkLaw.D.A20160061630
open DkLaw

def law : Law :=
  ⟨"A20160061630", "/eli/lta/2016/616", "LOVH",
   "Lov for Grønland om kontrol med eksport af produkter med dobbelt anvendelse", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 5, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 10, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 4⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 4, stk. 2", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 6, stk. 3", "16", 2⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 2", "3", 0⟩, ⟨"§ 7, stk. 2", "4", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 2", "5", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 10, stk. 1", "7", 1⟩, ⟨"§ 10, stk. 1", "8", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 13, stk. 1", "13", 2⟩, ⟨"§ 13, stk. 1", "13", 3⟩, ⟨"§ 15", "9", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 19, stk. 3", "3", 1⟩, ⟨"§ 19, stk. 3", "3", 2⟩, ⟨"§ 19, stk. 5", "13", 0⟩, ⟨"§ 19, stk. 6", "13", 0⟩, ⟨"§ 19, stk. 7", "14", 0⟩, ⟨"§ 19, stk. 10", "13", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20160061630
