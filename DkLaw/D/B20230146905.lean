import DkLaw.Basic

namespace DkLaw.D.B20230146905
open DkLaw

def law : Law :=
  ⟨"B20230146905", "/eli/lta/2023/1469", "BEKH",
   "Bekendtgørelse om hjemmetræning og samarbejdet med forældre til børn og unge, der på grund af betydelig og varigt nedsat fysisk eller psykisk funktionsevne har behov for hjælp eller særlig støtte efte", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 8, []⟩ .leaf)) "4" ⟨"active", 6, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 5, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 2⟩, ⟨"§ 3, stk. 1", "2", 3⟩, ⟨"§ 3, stk. 8", "3", 1⟩, ⟨"§ 3, stk. 8", "3", 2⟩, ⟨"§ 3, stk. 8", "3", 3⟩, ⟨"§ 3, stk. 8", "3", 4⟩, ⟨"§ 3, stk. 8", "3", 5⟩, ⟨"§ 3, stk. 8", "3", 6⟩, ⟨"§ 3, stk. 8", "3", 7⟩, ⟨"§ 4, stk. 6", "4", 1⟩, ⟨"§ 6, stk. 4", "6", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230146905
