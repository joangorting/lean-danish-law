import DkLaw.Basic

namespace DkLaw.D.B19920016203
open DkLaw

def law : Law :=
  ⟨"B19920016203", "/eli/lta/1992/162", "ANDH",
   "Anordning om udmøntning af skillemønt i anledning af Hendes Majestæt Dronningens og Hans Kongelige Højhed Prinsens sølvbryllup den 10. juni 1992", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19920016203
