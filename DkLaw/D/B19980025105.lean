import DkLaw.Basic

namespace DkLaw.D.B19980025105
open DkLaw

def law : Law :=
  ⟨"B19980025105", "/eli/lta/1998/251", "BEKH",
   "Bekendtgørelse om efterforskning og indvinding af råstoffer ved bundgarn og sømærker", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 1, stk. 2", "9", 1⟩, ⟨"§ 4", "2", 1⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 2", "2", 0⟩, ⟨"§ 6, stk. 2", "3", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19980025105
