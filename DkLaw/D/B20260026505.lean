import DkLaw.Basic

namespace DkLaw.D.B20260026505
open DkLaw

def law : Law :=
  ⟨"B20260026505", "/eli/lta/2026/265", "BEKH",
   "Bekendtgørelse om omsætningsgrænsen og bagatelgrænsen for butikker omfattet af § 5 i lov om detailsalg fra butikker m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 5", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260026505
