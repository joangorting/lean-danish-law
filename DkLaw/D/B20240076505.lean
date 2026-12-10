import DkLaw.Basic

namespace DkLaw.D.B20240076505
open DkLaw

def law : Law :=
  ⟨"B20240076505", "/eli/lta/2024/765", "BEKH",
   "Bekendtgørelse om sikkerhed ved sejlads med fritidsfartøjer samt sikkerhedskrav til fritidsfartøjer over 24 meter i længde", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 9", "5", 4⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 11, stk. 2", "10", 2⟩, ⟨"§ 11, stk. 2", "10", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240076505
