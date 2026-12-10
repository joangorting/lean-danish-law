import DkLaw.Basic

namespace DkLaw.D.B20240078505
open DkLaw

def law : Law :=
  ⟨"B20240078505", "/eli/lta/2024/785", "BEKH",
   "Bekendtgørelse for Færøerne om en forsøgsordning med udgang i form af frigang", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "42", 1⟩, ⟨"§ 1", "43", 0⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 6", "11", 0⟩, ⟨"§ 6", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 42", "missing_para"⟩, ⟨"§ 1", "§ 43", "missing_para"⟩, ⟨"§ 6", "§ 11", "missing_para"⟩, ⟨"§ 6", "§ 12", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240078505
