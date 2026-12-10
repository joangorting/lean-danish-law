import DkLaw.Basic

namespace DkLaw.D.B20150088505
open DkLaw

def law : Law :=
  ⟨"B20150088505", "/eli/lta/2015/885", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om gennemførelse af Kommissionens beslutning af 20. december 2007 vedrørende den tekniske specifikation for interoperabilitet for »sikkerhed i jernbanetun", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150088505
