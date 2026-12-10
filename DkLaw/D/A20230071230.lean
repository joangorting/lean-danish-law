import DkLaw.Basic

namespace DkLaw.D.A20230071230
open DkLaw

def law : Law :=
  ⟨"A20230071230", "/eli/lta/2023/712", "LOVH",
   "Lov om opsigelse af dobbeltbeskatningsoverenskomst mellem Danmark og Rusland og gennemførelse af defensive foranstaltninger mod Rusland", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230071230
