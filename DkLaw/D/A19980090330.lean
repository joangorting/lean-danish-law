import DkLaw.Basic

namespace DkLaw.D.A19980090330
open DkLaw

def law : Law :=
  ⟨"A19980090330", "/eli/lta/1998/903", "LOVH",
   "Lov om afvikling af Kongeriget Danmarks Hypotekbank og Finansforvaltning", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 1⟩, ⟨"§ 3", "1", 2⟩, ⟨"§ 5", "6", 0⟩, ⟨"§ 14", "6", 1⟩, ⟨"§ 14", "6 a", 1⟩, ⟨"§ 14", "6 a", 3⟩, ⟨"§ 18", "15", 0⟩, ⟨"§ 19", "12 a", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 14", "§ 6 a", "missing_para"⟩, ⟨"§ 14", "§ 6 a", "missing_para"⟩, ⟨"§ 19", "§ 12 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19980090330
