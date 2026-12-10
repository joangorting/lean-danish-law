import DkLaw.Basic

namespace DkLaw.D.B19380003505
open DkLaw

def law : Law :=
  ⟨"B19380003505", "/eli/lta/1938/35", "BEKH",
   "Bekendtgørelse om de Lægerne paahvilende Optegnelser og Indberetninger angaaende Fødsler, ved hvilke de har ydet Fødselshjælp uden Medvirken af Jordemoder.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "5", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 7", "22", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7", "§ 22", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19380003505
