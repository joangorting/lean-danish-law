import DkLaw.Basic

namespace DkLaw.D.B19990072805
open DkLaw

def law : Law :=
  ⟨"B19990072805", "/eli/lta/1999/728", "BEKH",
   "Bekendtgørelse om udvidelse af anvendelsesområdet for bekendtgørelse om patent på opfindelser af lægemidler og bekendtgørelse om patent på opfindelser af næringsmidler og patent på fremgangsmåder ved ", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19990072805
