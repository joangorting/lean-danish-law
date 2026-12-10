import DkLaw.Basic

namespace DkLaw.D.B20060143405
open DkLaw

def law : Law :=
  ⟨"B20060143405", "/eli/lta/2006/1434", "BEKH",
   "Bekendtgørelse om inddragelse af offentligheden ved regionsrådets udarbejdelse af oversigt over undersøgelses- og afværgeindsatsen i forhold til jord- og grundvandsforureninger", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060143405
