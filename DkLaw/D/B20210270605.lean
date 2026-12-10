import DkLaw.Basic

namespace DkLaw.D.B20210270605
open DkLaw

def law : Law :=
  ⟨"B20210270605", "/eli/lta/2021/2706", "BEKH",
   "Bekendtgørelse for Grønland om gennemførelse af Kommissionens gennemførelsesforordning (EU) nr. 2018/1212 af 3. september 2018 om fastsættelse af minimumskrav vedrørende gennemførelsen af bestemmelser", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 1", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210270605
