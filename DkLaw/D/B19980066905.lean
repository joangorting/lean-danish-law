import DkLaw.Basic

namespace DkLaw.D.B19980066905
open DkLaw

def law : Law :=
  ⟨"B19980066905", "/eli/lta/1998/669", "BEKH",
   "Bekendtgørelse om aftale om regionalt kulturforsøg i Århus Kommune", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "5", 0⟩, ⟨"§ 3", "7", 0⟩, ⟨"§ 3", "11", 1⟩, ⟨"§ 3", "11", 3⟩, ⟨"§ 3", "12", 0⟩, ⟨"§ 3", "13", 1⟩, ⟨"§ 3", "34", 3⟩, ⟨"§ 3", "34", 4⟩, ⟨"§ 3", "16 a", 0⟩, ⟨"§ 3", "16 b", 0⟩, ⟨"§ 3", "25", 0⟩, ⟨"§ 4, stk. 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3", "§ 5", "missing_para"⟩, ⟨"§ 3", "§ 7", "missing_para"⟩, ⟨"§ 3", "§ 11", "missing_para"⟩, ⟨"§ 3", "§ 11", "missing_para"⟩, ⟨"§ 3", "§ 12", "missing_para"⟩, ⟨"§ 3", "§ 13", "missing_para"⟩, ⟨"§ 3", "§ 34", "missing_para"⟩, ⟨"§ 3", "§ 34", "missing_para"⟩, ⟨"§ 3", "§ 16 a", "missing_para"⟩, ⟨"§ 3", "§ 16 b", "missing_para"⟩, ⟨"§ 3", "§ 25", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19980066905
