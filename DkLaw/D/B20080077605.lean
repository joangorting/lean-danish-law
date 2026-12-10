import DkLaw.Basic

namespace DkLaw.D.B20080077605
open DkLaw

def law : Law :=
  ⟨"B20080077605", "/eli/lta/2008/776", "BEKH",
   "Bekendtgørelse for Grønland om anvendelse af internationale regnskabsstandarder for virksomheder omfattet af årsregnskabsloven (IFRS-bekendtgørelsen)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 4, stk. 1", "16", 0⟩, ⟨"§ 4, stk. 1", "17", 1⟩, ⟨"§ 4, stk. 1", "19", 2⟩, ⟨"§ 4, stk. 1", "19", 3⟩, ⟨"§ 4, stk. 1", "20", 1⟩, ⟨"§ 4, stk. 1", "21", 1⟩, ⟨"§ 4, stk. 1", "21", 2⟩, ⟨"§ 4, stk. 1", "22", 3⟩, ⟨"§ 4, stk. 1", "23", 0⟩, ⟨"§ 4, stk. 1", "67", 0⟩, ⟨"§ 4, stk. 1", "70", 0⟩, ⟨"§ 4, stk. 1", "75", 0⟩, ⟨"§ 4, stk. 1", "78", 3⟩, ⟨"§ 4, stk. 1", "79", 0⟩, ⟨"§ 4, stk. 1", "95", 0⟩, ⟨"§ 4, stk. 1", "96", 1⟩, ⟨"§ 4, stk. 1", "97", 0⟩, ⟨"§ 4, stk. 1", "98 c", 0⟩, ⟨"§ 4, stk. 1", "103", 0⟩, ⟨"§ 4, stk. 1", "106 a", 0⟩, ⟨"§ 4, stk. 1", "114", 0⟩, ⟨"§ 4, stk. 1", "115", 0⟩, ⟨"§ 4, stk. 1", "116", 2⟩, ⟨"§ 4, stk. 1", "117", 0⟩, ⟨"§ 4, stk. 1", "125", 0⟩, ⟨"§ 4, stk. 1", "126", 4⟩, ⟨"§ 4, stk. 2", "5", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "101", 1⟩, ⟨"§ 7, stk. 2", "41", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 1", "§ 16", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 17", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 19", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 19", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 20", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 21", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 21", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 22", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 23", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 67", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 70", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 75", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 78", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 79", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 95", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 96", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 97", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 98 c", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 103", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 106 a", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 114", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 115", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 116", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 117", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 125", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 126", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 101", "missing_para"⟩, ⟨"§ 7, stk. 2", "§ 41", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080077605
