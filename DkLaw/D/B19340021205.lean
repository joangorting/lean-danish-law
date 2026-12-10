import DkLaw.Basic

namespace DkLaw.D.B19340021205
open DkLaw

def law : Law :=
  ⟨"B19340021205", "/eli/lta/1934/212", "BEKH",
   "Bekendtgørelse om Fredning af Planten Stor Troldurt paa ejendommen Matr.nr. 9 z af Skærlund By, Brande Sogn, under Vejle Amt.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19340021205
