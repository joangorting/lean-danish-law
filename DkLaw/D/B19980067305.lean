import DkLaw.Basic

namespace DkLaw.D.B19980067305
open DkLaw

def law : Law :=
  ⟨"B19980067305", "/eli/lta/1998/673", "BEKH",
   "Bekendtgørelse om aftale om regionalt kulturforsøg i Vestsjællands Amtskommune", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "3 c", 0⟩, ⟨"§ 3", "3 d", 0⟩, ⟨"§ 3", "11", 1⟩, ⟨"§ 3", "11", 3⟩, ⟨"§ 3", "12", 0⟩, ⟨"§ 3", "13", 1⟩, ⟨"§ 3", "17", 0⟩, ⟨"§ 3", "18", 0⟩, ⟨"§ 3", "20", 0⟩, ⟨"§ 3", "21", 0⟩, ⟨"§ 3", "26", 0⟩, ⟨"§ 3", "30", 0⟩, ⟨"§ 3", "34", 3⟩, ⟨"§ 3", "34", 4⟩, ⟨"§ 3", "15", 0⟩, ⟨"§ 3", "16", 0⟩, ⟨"§ 3", "24", 2⟩, ⟨"§ 3", "25", 0⟩, ⟨"§ 3", "10", 0⟩, ⟨"§ 4, stk. 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3", "§ 3 c", "missing_para"⟩, ⟨"§ 3", "§ 3 d", "missing_para"⟩, ⟨"§ 3", "§ 11", "missing_para"⟩, ⟨"§ 3", "§ 11", "missing_para"⟩, ⟨"§ 3", "§ 12", "missing_para"⟩, ⟨"§ 3", "§ 13", "missing_para"⟩, ⟨"§ 3", "§ 17", "missing_para"⟩, ⟨"§ 3", "§ 18", "missing_para"⟩, ⟨"§ 3", "§ 20", "missing_para"⟩, ⟨"§ 3", "§ 21", "missing_para"⟩, ⟨"§ 3", "§ 26", "missing_para"⟩, ⟨"§ 3", "§ 30", "missing_para"⟩, ⟨"§ 3", "§ 34", "missing_para"⟩, ⟨"§ 3", "§ 34", "missing_para"⟩, ⟨"§ 3", "§ 15", "missing_para"⟩, ⟨"§ 3", "§ 16", "missing_para"⟩, ⟨"§ 3", "§ 24", "missing_para"⟩, ⟨"§ 3", "§ 25", "missing_para"⟩, ⟨"§ 3", "§ 10", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19980067305
