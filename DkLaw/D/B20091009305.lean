import DkLaw.Basic

namespace DkLaw.D.B20091009305
open DkLaw

def law : Law :=
  ⟨"B20091009305", "/eli/retsinfo/2009/10093", "BEKH",
   "Bestemmelser om erhvervsmæssig målflyvning, mål-bugsering, reklameflyvning og reklamenedkastning", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20091009305
