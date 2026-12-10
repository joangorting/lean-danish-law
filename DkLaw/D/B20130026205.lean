import DkLaw.Basic

namespace DkLaw.D.B20130026205
open DkLaw

def law : Law :=
  ⟨"B20130026205", "/eli/lta/2013/262", "BEKH",
   "Bekendtgørelse om anvendelse af administrative bødeforelæg ved overtrædelse af lov om fremme af energibesparelser i bygninger eller regler udstedt i medfør heraf", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 2", "6", 1⟩, ⟨"§ 2", "6", 0⟩, ⟨"§ 2", "6", 4⟩, ⟨"§ 2", "7", 1⟩, ⟨"§ 2", "7", 2⟩, ⟨"§ 2", "8", 1⟩, ⟨"§ 2", "8", 5⟩, ⟨"§ 2", "8", 2⟩, ⟨"§ 2", "8", 4⟩, ⟨"§ 2", "8 a", 0⟩, ⟨"§ 2", "8 b", 1⟩, ⟨"§ 2", "8 b", 3⟩, ⟨"§ 2", "15 a", 1⟩, ⟨"§ 2", "19", 1⟩, ⟨"§ 2", "20", 0⟩, ⟨"§ 2", "27", 0⟩, ⟨"§ 2", "31 a", 0⟩, ⟨"§ 2", "31 b", 2⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "16", 2⟩, ⟨"§ 3", "20", 0⟩, ⟨"§ 3", "21", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 6", "missing_para"⟩, ⟨"§ 2", "§ 6", "missing_para"⟩, ⟨"§ 2", "§ 6", "missing_para"⟩, ⟨"§ 2", "§ 7", "missing_para"⟩, ⟨"§ 2", "§ 7", "missing_para"⟩, ⟨"§ 2", "§ 8", "missing_para"⟩, ⟨"§ 2", "§ 8", "missing_para"⟩, ⟨"§ 2", "§ 8", "missing_para"⟩, ⟨"§ 2", "§ 8", "missing_para"⟩, ⟨"§ 2", "§ 8 a", "missing_para"⟩, ⟨"§ 2", "§ 8 b", "missing_para"⟩, ⟨"§ 2", "§ 8 b", "missing_para"⟩, ⟨"§ 2", "§ 15 a", "missing_para"⟩, ⟨"§ 2", "§ 19", "missing_para"⟩, ⟨"§ 2", "§ 20", "missing_para"⟩, ⟨"§ 2", "§ 27", "missing_para"⟩, ⟨"§ 2", "§ 31 a", "missing_para"⟩, ⟨"§ 2", "§ 31 b", "missing_para"⟩, ⟨"§ 3", "§ 16", "missing_para"⟩, ⟨"§ 3", "§ 20", "missing_para"⟩, ⟨"§ 3", "§ 21", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130026205
