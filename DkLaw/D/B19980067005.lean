import DkLaw.Basic

namespace DkLaw.D.B19980067005
open DkLaw

def law : Law :=
  ⟨"B19980067005", "/eli/lta/1998/670", "BEKH",
   "Bekendtgørelse om aftale om regionalt kulturforsøg i Odense Kommune", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "7", 0⟩, ⟨"§ 3", "11", 1⟩, ⟨"§ 3", "11", 3⟩, ⟨"§ 3", "12", 0⟩, ⟨"§ 3", "26", 0⟩, ⟨"§ 3", "30", 0⟩, ⟨"§ 3", "16 a", 0⟩, ⟨"§ 3", "16 b", 0⟩, ⟨"§ 3", "9", 1⟩, ⟨"§ 3", "9", 2⟩, ⟨"§ 3", "17", 0⟩, ⟨"§ 4, stk. 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3", "§ 7", "missing_para"⟩, ⟨"§ 3", "§ 11", "missing_para"⟩, ⟨"§ 3", "§ 11", "missing_para"⟩, ⟨"§ 3", "§ 12", "missing_para"⟩, ⟨"§ 3", "§ 26", "missing_para"⟩, ⟨"§ 3", "§ 30", "missing_para"⟩, ⟨"§ 3", "§ 16 a", "missing_para"⟩, ⟨"§ 3", "§ 16 b", "missing_para"⟩, ⟨"§ 3", "§ 9", "missing_para"⟩, ⟨"§ 3", "§ 9", "missing_para"⟩, ⟨"§ 3", "§ 17", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19980067005
