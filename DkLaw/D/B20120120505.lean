import DkLaw.Basic

namespace DkLaw.D.B20120120505
open DkLaw

def law : Law :=
  ⟨"B20120120505", "/eli/lta/2012/1205", "BEKH",
   "Bekendtgørelse om indberetning af værdien af pensionsordninger m.v. til brug for opgørelse af fradrag i efterløn, delpension og fleksydelse", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 4, stk. 2", "5", 0⟩, ⟨"§ 4, stk. 2", "5", 3⟩, ⟨"§ 4, stk. 3", "6", 0⟩, ⟨"§ 5, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 5, stk. 7", "4", 1⟩, ⟨"§ 5, stk. 7", "5", 2⟩, ⟨"§ 5, stk. 7", "5", 3⟩, ⟨"§ 5, stk. 7", "5", 4⟩, ⟨"§ 5, stk. 7", "5", 5⟩, ⟨"§ 5, stk. 7", "5", 6⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7, stk. 3", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120120505
