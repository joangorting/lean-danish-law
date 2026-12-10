import DkLaw.Basic

namespace DkLaw.D.B19970071705
open DkLaw

def law : Law :=
  ⟨"B19970071705", "/eli/lta/1997/717", "BEKH",
   "Bekendtgørelse om ansættelse af videnskabelige medarbejdere ved arkiver, biblioteker, museer mv. under Kulturministeriet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "9", 0⟩, ⟨"§ 1, stk. 3", "10", 0⟩, ⟨"§ 1, stk. 4", "11", 0⟩, ⟨"§ 2", "10", 2⟩, ⟨"§ 2", "11", 1⟩, ⟨"§ 2", "3", 3⟩, ⟨"§ 3, stk. 3", "2", 0⟩, ⟨"§ 4, stk. 1", "4", 0⟩, ⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 1", "9", 2⟩, ⟨"§ 4, stk. 1", "9", 3⟩, ⟨"§ 4, stk. 1", "9", 4⟩, ⟨"§ 4, stk. 1", "9", 5⟩, ⟨"§ 4, stk. 1", "9", 6⟩, ⟨"§ 11", "10", 3⟩, ⟨"§ 11", "10", 4⟩, ⟨"§ 11", "10", 2⟩, ⟨"§ 14", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19970071705
