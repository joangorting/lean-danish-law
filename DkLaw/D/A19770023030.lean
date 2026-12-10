import DkLaw.Basic

namespace DkLaw.D.A19770023030
open DkLaw

def law : Law :=
  ⟨"A19770023030", "/eli/lta/1977/230", "LOVH",
   "Lov om midlertidig indbetaling fra staten til Arbejdsmarkedets Tillægspension af visse dyrtidsportioner", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 3", "1", 1⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4, stk. 1", "2", 2⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 7", "7 a", 0⟩, ⟨"§ 8", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7", "§ 7 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19770023030
