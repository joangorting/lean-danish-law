import DkLaw.Basic

namespace DkLaw.D.B19890010405
open DkLaw

def law : Law :=
  ⟨"B19890010405", "/eli/lta/1989/104", "BEKH",
   "Bekendtgørelse om kompensation for arbejdsgivernes bidrag til Arbejdsmarkedets Tillægspension (Om beregning og udbetaling m.v. af kompensation)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 2", "5", 0⟩, ⟨"§ 3, stk. 2", "6", 2⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 3", "3", 2⟩, ⟨"§ 9, stk. 3", "9", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19890010405
