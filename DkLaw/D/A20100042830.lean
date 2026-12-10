import DkLaw.Basic

namespace DkLaw.D.A20100042830
open DkLaw

def law : Law :=
  ⟨"A20100042830", "/eli/lta/2010/428", "LOVH",
   "Lov om indgåelse af protokol om ændring af dobbeltbeskatningsoverenskomsten mellem Danmark og Polen", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1 a", 2⟩, ⟨"§ 2", "1 a", 3⟩, ⟨"§ 3", "1 a", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 1 a", "missing_para"⟩, ⟨"§ 2", "§ 1 a", "missing_para"⟩, ⟨"§ 3", "§ 1 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20100042830
