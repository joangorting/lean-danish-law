import DkLaw.Basic

namespace DkLaw.D.B20170094305
open DkLaw

def law : Law :=
  ⟨"B20170094305", "/eli/lta/2017/943", "BEKH",
   "Bekendtgørelse om bestemmelser efter den tidligere statstjenestemandslovgivning, der forbliver i kraft", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "36", 5⟩, ⟨"§ 1", "37", 0⟩, ⟨"§ 1", "42", 3⟩, ⟨"§ 1", "53", 3⟩, ⟨"§ 1", "53", 4⟩, ⟨"§ 1", "103", 2⟩, ⟨"§ 1", "106", 0⟩, ⟨"§ 1", "107", 0⟩, ⟨"§ 1", "116", 1⟩, ⟨"§ 2", "2", 0⟩, ⟨"§ 2", "5", 1⟩, ⟨"§ 2", "5", 2⟩, ⟨"§ 2", "5", 3⟩, ⟨"§ 2", "10", 1⟩, ⟨"§ 2", "10", 2⟩, ⟨"§ 2", "10", 3⟩, ⟨"§ 2", "10", 5⟩, ⟨"§ 2", "11", 2⟩, ⟨"§ 2", "12", 0⟩, ⟨"§ 2", "98", 3⟩, ⟨"§ 2", "98", 4⟩, ⟨"§ 2", "144", 2⟩, ⟨"§ 2", "274", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 36", "missing_para"⟩, ⟨"§ 1", "§ 37", "missing_para"⟩, ⟨"§ 1", "§ 42", "missing_para"⟩, ⟨"§ 1", "§ 53", "missing_para"⟩, ⟨"§ 1", "§ 53", "missing_para"⟩, ⟨"§ 1", "§ 103", "missing_para"⟩, ⟨"§ 1", "§ 106", "missing_para"⟩, ⟨"§ 1", "§ 107", "missing_para"⟩, ⟨"§ 1", "§ 116", "missing_para"⟩, ⟨"§ 2", "§ 5", "missing_para"⟩, ⟨"§ 2", "§ 5", "missing_para"⟩, ⟨"§ 2", "§ 5", "missing_para"⟩, ⟨"§ 2", "§ 10", "missing_para"⟩, ⟨"§ 2", "§ 10", "missing_para"⟩, ⟨"§ 2", "§ 10", "missing_para"⟩, ⟨"§ 2", "§ 10", "missing_para"⟩, ⟨"§ 2", "§ 11", "missing_para"⟩, ⟨"§ 2", "§ 12", "missing_para"⟩, ⟨"§ 2", "§ 98", "missing_para"⟩, ⟨"§ 2", "§ 98", "missing_para"⟩, ⟨"§ 2", "§ 144", "missing_para"⟩, ⟨"§ 2", "§ 274", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170094305
