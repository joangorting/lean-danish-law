import DkLaw.Basic

namespace DkLaw.D.A20100153130
open DkLaw

def law : Law :=
  ⟨"A20100153130", "/eli/lta/2010/1531", "LOVH",
   "Lov om økonomiske og administrative forhold for modtagere af driftstilskud fra Kulturministeriet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "7", 0⟩, ⟨"§ 1, stk. 4", "13", 0⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 4, stk. 3", "9", 0⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 13, stk. 1", "9", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "9", 0⟩, ⟨"§ 14, stk. 2", "3", 0⟩, ⟨"§ 14, stk. 2", "5", 0⟩, ⟨"§ 15", "5", 0⟩, ⟨"§ 22", "6", 0⟩, ⟨"§ 23", "13", 0⟩, ⟨"§ 24", "12", 0⟩, ⟨"§ 25", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20100153130
