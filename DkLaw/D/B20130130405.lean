import DkLaw.Basic

namespace DkLaw.D.B20130130405
open DkLaw

def law : Law :=
  ⟨"B20130130405", "/eli/lta/2013/1304", "BEKH",
   "Bekendtgørelse om revisors erklæring om olieberedskab m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 7, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 7", "4", 2⟩, ⟨"§ 4, stk. 7", "4", 3⟩, ⟨"§ 4, stk. 7", "4", 4⟩, ⟨"§ 4, stk. 7", "4", 5⟩, ⟨"§ 4, stk. 7", "4", 6⟩, ⟨"§ 5", "3", 2⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 6", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130130405
