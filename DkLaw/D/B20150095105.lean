import DkLaw.Basic

namespace DkLaw.D.B20150095105
open DkLaw

def law : Law :=
  ⟨"B20150095105", "/eli/lta/2015/951", "BEKH",
   "Bekendtgørelse om supplerende bestemmelser for 20-årige tilsagn om tilskud til miljøvenlige jordbrugsforanstaltninger", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 7, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 7, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "52", 1⟩, ⟨"§ 3, stk. 1", "52", 2⟩, ⟨"§ 3, stk. 1", "53", 1⟩, ⟨"§ 3, stk. 1", "53", 2⟩, ⟨"§ 3, stk. 1", "53", 3⟩, ⟨"§ 3, stk. 2", "56", 1⟩, ⟨"§ 3, stk. 2", "56", 2⟩, ⟨"§ 3, stk. 2", "57", 1⟩, ⟨"§ 3, stk. 2", "57", 2⟩, ⟨"§ 3, stk. 3", "51", 1⟩, ⟨"§ 3, stk. 3", "51", 2⟩, ⟨"§ 3, stk. 3", "53", 3⟩, ⟨"§ 3, stk. 3", "76", 2⟩, ⟨"§ 3, stk. 3", "79", 1⟩, ⟨"§ 3, stk. 4", "51", 1⟩, ⟨"§ 3, stk. 4", "51", 2⟩, ⟨"§ 3, stk. 4", "53", 3⟩, ⟨"§ 3, stk. 4", "76", 2⟩, ⟨"§ 3, stk. 4", "79", 1⟩, ⟨"§ 3, stk. 5", "41", 1⟩, ⟨"§ 3, stk. 5", "41", 2⟩, ⟨"§ 3, stk. 5", "43", 3⟩, ⟨"§ 3, stk. 5", "70", 2⟩, ⟨"§ 3, stk. 5", "72 a", 1⟩, ⟨"§ 3, stk. 6", "41", 1⟩, ⟨"§ 3, stk. 6", "41", 2⟩, ⟨"§ 3, stk. 6", "43", 3⟩, ⟨"§ 3, stk. 6", "70", 2⟩, ⟨"§ 3, stk. 7", "42", 1⟩, ⟨"§ 3, stk. 7", "42", 2⟩, ⟨"§ 3, stk. 7", "43", 3⟩, ⟨"§ 3, stk. 7", "69", 2⟩, ⟨"§ 4", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 1", "§ 52", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 52", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 53", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 53", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 53", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 56", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 56", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 57", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 57", "missing_para"⟩, ⟨"§ 3, stk. 3", "§ 51", "missing_para"⟩, ⟨"§ 3, stk. 3", "§ 51", "missing_para"⟩, ⟨"§ 3, stk. 3", "§ 53", "missing_para"⟩, ⟨"§ 3, stk. 3", "§ 76", "missing_para"⟩, ⟨"§ 3, stk. 3", "§ 79", "missing_para"⟩, ⟨"§ 3, stk. 4", "§ 51", "missing_para"⟩, ⟨"§ 3, stk. 4", "§ 51", "missing_para"⟩, ⟨"§ 3, stk. 4", "§ 53", "missing_para"⟩, ⟨"§ 3, stk. 4", "§ 76", "missing_para"⟩, ⟨"§ 3, stk. 4", "§ 79", "missing_para"⟩, ⟨"§ 3, stk. 5", "§ 41", "missing_para"⟩, ⟨"§ 3, stk. 5", "§ 41", "missing_para"⟩, ⟨"§ 3, stk. 5", "§ 43", "missing_para"⟩, ⟨"§ 3, stk. 5", "§ 70", "missing_para"⟩, ⟨"§ 3, stk. 5", "§ 72 a", "missing_para"⟩, ⟨"§ 3, stk. 6", "§ 41", "missing_para"⟩, ⟨"§ 3, stk. 6", "§ 41", "missing_para"⟩, ⟨"§ 3, stk. 6", "§ 43", "missing_para"⟩, ⟨"§ 3, stk. 6", "§ 70", "missing_para"⟩, ⟨"§ 3, stk. 7", "§ 42", "missing_para"⟩, ⟨"§ 3, stk. 7", "§ 42", "missing_para"⟩, ⟨"§ 3, stk. 7", "§ 43", "missing_para"⟩, ⟨"§ 3, stk. 7", "§ 69", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150095105
