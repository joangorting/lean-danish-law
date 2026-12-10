import DkLaw.Basic

namespace DkLaw.D.A20120011830
open DkLaw

def law : Law :=
  ⟨"A20120011830", "/eli/lta/2012/118", "LOVH",
   "Lov om gensidig bistand ved inddrivelse af fordringer i forbindelse med skatter, afgifter og andre foranstaltninger samt administrativt samarbejde på beskatningsområdet", "International bistandsloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 3", "8", 0⟩, ⟨"§ 9", "39", 3⟩, ⟨"§ 10", "7", 11⟩, ⟨"§ 12", "38", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9", "§ 39", "missing_para"⟩, ⟨"§ 10", "§ 7, stk. 11", "stk_out_of_range"⟩, ⟨"§ 12", "§ 38", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20120011830
