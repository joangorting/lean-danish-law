import DkLaw.Basic

namespace DkLaw.D.B19500041003
open DkLaw

def law : Law :=
  ⟨"B19500041003", "/eli/lta/1950/410", "ANDH",
   "Kongelig anordning om ændring i anordning nr. 169 af 13. april 1948 angående fuldbyrdelse af fængselsstraf for personer, der er dømt efter lov nr. 395 af 12. juli 1946 om straf for krigsforbrydelser.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19500041003
