import DkLaw.Basic

namespace DkLaw.D.B19480016903
open DkLaw

def law : Law :=
  ⟨"B19480016903", "/eli/lta/1948/169", "ANDH",
   "Anordning angaaende Fuldbyrdelse af Fængselsstraf for Personer, der er dømt efter Lov Nr. 395 af 12. Juli 1946 om Straf for Krigsforbrydelser.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19480016903
