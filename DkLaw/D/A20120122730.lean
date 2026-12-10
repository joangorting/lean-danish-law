import DkLaw.Basic

namespace DkLaw.D.A20120122730
open DkLaw

def law : Law :=
  ⟨"A20120122730", "/eli/lta/2012/1227", "LOVH",
   "Lov om indgåelse af tillægsaftaler til den dansk-grønlandske dobbeltbeskatningsaftale", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "5", 0⟩, ⟨"§ 4, stk. 2", "2", 0⟩, ⟨"§ 4, stk. 3", "3", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 5", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20120122730
