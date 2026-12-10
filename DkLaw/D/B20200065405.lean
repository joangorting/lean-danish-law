import DkLaw.Basic

namespace DkLaw.D.B20200065405
open DkLaw

def law : Law :=
  ⟨"B20200065405", "/eli/lta/2020/654", "BEKH",
   "Bekendtgørelse om administration af internationale naturbeskyttelsesområder samt beskyttelse af visse arter for så vidt angår kystbeskyttelsesforanstaltninger samt etablering og udvidelse af visse anl", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 10, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 5, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 0⟩, ⟨"§ 2", "16 a", 1⟩, ⟨"§ 2", "16 a", 3⟩, ⟨"§ 2", "16 b", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 5", "2", 0⟩, ⟨"§ 5, stk. 2", "4", 3⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 6, stk. 5", "6", 2⟩, ⟨"§ 6, stk. 5", "6", 3⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "6", 3⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 11, stk. 6", "11", 2⟩, ⟨"§ 12", "9", 1⟩, ⟨"§ 12", "9", 2⟩, ⟨"§ 12", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 16 a", "missing_para"⟩, ⟨"§ 2", "§ 16 a", "missing_para"⟩, ⟨"§ 2", "§ 16 b", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200065405
