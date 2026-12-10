import DkLaw.Basic

namespace DkLaw.D.B20100094605
open DkLaw

def law : Law :=
  ⟨"B20100094605", "/eli/lta/2010/946", "BEKH",
   "Bekendtgørelse om ansættelse og bedømmelse af videnskabelige medarbejdere ved De Nationale Geologiske Undersøgelser for Danmark og Grønland", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "9", 0⟩, ⟨"§ 4, stk. 1", "10", 0⟩, ⟨"§ 9", "4", 3⟩, ⟨"§ 10", "4", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100094605
