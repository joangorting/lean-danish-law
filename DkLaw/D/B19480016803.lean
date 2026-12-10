import DkLaw.Basic

namespace DkLaw.D.B19480016803
open DkLaw

def law : Law :=
  ⟨"B19480016803", "/eli/lta/1948/168", "ANDH",
   "Kongelig Anordning om Fuldbyrdelse af Livsstraf idømt i Medfør af Lov Nr. 395 af 12. Juli 1946 om Straf for Krigsforbrydelser.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19480016803
