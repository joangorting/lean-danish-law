import DkLaw.Basic

namespace DkLaw.D.B20070141505
open DkLaw

def law : Law :=
  ⟨"B20070141505", "/eli/lta/2007/1415", "BEKH",
   "Bekendtgørelse om fastsættelse af bidrag for 2008 fra private arbejdsgivere til finansiering af kommunernes indbetaling af ATP-bidrag ved udbetaling af sygedagpenge og barseldagpenge", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070141505
